# Malware Detector

A web-based tool to detect known malware signatures in files using SHA-256 hash comparison.

## Features

- **File Upload**: Drag and drop or click to upload files for scanning
- **Hash-based Detection**: Compares file SHA-256 hashes against a database of known malware signatures
- **Real-time Results**: Instant feedback on file safety status
- **Modern UI**: Clean, responsive web interface
- **Statistics**: Track scanned files and detected threats

## Tech Stack

- **Backend**: Java 11+ with built-in HTTP server
- **Frontend**: HTML5, CSS3, JavaScript (ES6+)
- **Hashing**: SHA-256 algorithm for file fingerprinting
- **Build Tool**: Maven

## Project Structure

```
malware-detector/
├── src/main/java/com/malwaredetector/
│   ├── MalwareDetector.java      # Core detection logic
│   └── WebServer.java           # HTTP server and API endpoints
├── web/
│   ├── index.html               # Main web interface
│   ├── style.css               # Styling and responsive design
│   └── script.js               # Frontend JavaScript logic
├── malware_database.txt         # Malware hash database
├── pom.xml                     # Maven configuration
└── README.md                   # This file
```

## Quick Start

### Prerequisites

- Java 11 or higher
- Maven 3.6 or higher

### Installation

1. **Clone or download the project**
   ```bash
   git clone <repository-url>
   cd malware-detector
   ```

2. **Build the project**
   ```bash
   mvn clean package
   ```

3. **Run the application**
   ```bash
   java -jar target/malware-detector-1.0.0.jar
   ```

4. **Open your browser**
   Navigate to `http://localhost:8080`

### Alternative: Run without building

```bash
# Compile and run directly
javac -d target/classes src/main/java/com/malwaredetector/*.java
java -cp target/classes com.malwaredetector.WebServer
```

## Usage

1. **Upload Files**: Drag and drop files onto the upload area or click to browse
2. **Scan**: Click the "Scan Files" button to analyze uploaded files
3. **View Results**: See detailed scan results including file hashes and threat status
4. **Statistics**: Monitor the number of files scanned and threats detected

## API Endpoints

- `GET /` - Main web interface
- `POST /scan` - Upload and scan files
- `GET /api/stats` - Get malware database statistics

## Malware Database

The tool uses a text file (`malware_database.txt`) containing SHA-256 hashes of known malware. Each hash should be on a separate line in lowercase format.

### Adding New Signatures

You can add new malware hashes by editing the `malware_database.txt` file:

```
# Add new hash (one per line)
a1b2c3d4e5f6789012345678901234567890abcdef1234567890abcdef1234567890
```

## Security Considerations

⚠️ **Important**: This tool is for educational and demonstration purposes only.

- The malware database contains sample hashes for testing
- Real malware detection requires comprehensive signature databases
- This tool only checks file hashes, not behavioral patterns
- Always use professional antivirus software for actual protection

## Development

### Building from Source

```bash
# Clean and compile
mvn clean compile

# Run tests (if any)
mvn test

# Package application
mvn package

# Run application
java -jar target/malware-detector-1.0.0.jar
```

### Customization

- **Database**: Modify `malware_database.txt` to add/remove signatures
- **UI**: Edit files in the `web/` directory to customize the interface
- **Detection**: Extend `MalwareDetector.java` for additional detection methods

## Troubleshooting

### Common Issues

1. **Port already in use**: Change the port in `WebServer.java` (line 15)
2. **File upload fails**: Check file permissions and size limits
3. **Database not loading**: Ensure `malware_database.txt` exists and is readable

### Logs

The application logs important information to the console:
- Server startup status
- Database loading results
- File scan results
- Error messages

## License

This project is for educational purposes only. Use at your own risk.

## Contributing

Feel free to submit issues, feature requests, or pull requests to improve the tool.

## Disclaimer

This malware detector is a demonstration tool and should not be used as a replacement for professional antivirus software. Always use reputable security solutions for actual malware protection.
