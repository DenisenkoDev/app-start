package main

import (
	"os"

	"gopkg.in/yaml.v3"
)

// ServerConfig определяет структуру конфигурации сервера
type ServerConfig struct {
	Host     string `yaml:"host"`
	Port     int    `yaml:"port"`
	Database struct {
		URL            string `yaml:"url"`
		MaxConnections int    `yaml:"max_connections"`
	} `yaml:"database"`
	LogLevel string `yaml:"log_level"`
}

// Config содержит общую структуру конфигурации
type Config struct {
	Server ServerConfig `yaml:"server"`
}

// LoadConfig загружает конфигурацию из YAML файла
func LoadConfig(filePath string) (*ServerConfig, error) {
	data, err := os.ReadFile(filePath)
	if err != nil {
		return nil, err
	}

	var config Config
	if err := yaml.Unmarshal(data, &config); err != nil {
		return nil, err
	}

	return &config.Server, nil
}
