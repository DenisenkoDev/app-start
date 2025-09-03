package main

import (
	"fmt"
	"log"

	"github.com/DenisenkoDev/app-start/server/handlers"
	"github.com/gin-gonic/gin"
)

func main() {

	config, err := LoadConfig("config.yaml")
	if err != nil {
		log.Fatalf("Ошибка загрузки конфигурации: %v", err)
	}

	r := gin.Default()

	// Применяем CORS middleware
	r.Use(handlers.CORSMiddleware())

	// Регистрируем маршруты
	handlers.RegisterRoutes(r)

	// Получаем порт из переменной окружения или используем 8085 по умолчанию
	port := config.Port

	log.Printf("API слушает на :%d", port)
	if err := r.Run(":" + fmt.Sprint(port)); err != nil {
		log.Fatal(err)
	}
}
