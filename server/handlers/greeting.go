package handlers

import (
	"encoding/json"
	"fmt"
	"time"

	"github.com/gin-gonic/gin"
)

type GreetingResponse struct {
	ServerTime        string `json:"server_time"`
	StatusCode        int    `json:"status_code"`
	RequestTime       string `json:"request_time"`
	Name              string `json:"name"`
	Message           string `json:"message"`
	NumbersOfRequests int    `json:"numbers_of_requests"`
}

func GreetingHandler(c *gin.Context) {
	start := time.Now()

	count++
	name := c.Query("name")
	if name == "" {
		name = "Master Gym"
	}

	duration := time.Since(start)

	response := GreetingResponse{
		ServerTime:        time.Now().Format("2006-01-02 15:04:05"),
		StatusCode:        200,
		RequestTime:       duration.String(),
		Name:              name,
		Message:           fmt.Sprintf("Hello, %s!", name),
		NumbersOfRequests: count,
	}

	// маршалим JSON
	jsonData, err := json.MarshalIndent(response, "", "  ")
	if err != nil {
		fmt.Println("error marshaling json:", err)
	}

	// логируем в консоль
	fmt.Printf(
		"\n[%s] %s %s from %s\nResponse:\n%s\n",
		time.Now().Format("2006-01-02 15:04:05"),
		c.Request.Method,
		c.Request.URL.String(),
		c.ClientIP(),
		string(jsonData),
	)

	// отправляем клиенту
	c.JSON(200, response)
}
