package handlers

import (
	"github.com/DenisenkoDev/app-start/server/models"
	"github.com/gin-gonic/gin"
)

var count = 0

func CORSMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		c.Writer.Header().Set("Access-Control-Allow-Origin", "*")
		c.Writer.Header().Set("Access-Control-Allow-Headers", "Content-Type, Authorization")
		c.Writer.Header().Set("Access-Control-Allow-Methods", "GET,POST,PUT,PATCH,DELETE,OPTIONS")

		if c.Request.Method == "OPTIONS" {
			c.AbortWithStatus(204)
			return
		}

		c.Next()
	}
}

func RegisterRoutes(r *gin.Engine) {
	r.GET("/api/health", HealthHandler)
	r.GET("/api/greeting", GreetingHandler)
	r.POST("/api/register", RegisterHandler)
}

func HealthHandler(c *gin.Context) {
	c.JSON(200, models.Health{Status: "ok"})
}
