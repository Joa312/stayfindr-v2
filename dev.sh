#!/bin/bash

# ============================================
# Stayfindr Marketplace - Development Script
# ============================================

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Project info
PROJECT_NAME="Stayfindr Marketplace"
VERSION="1.0.0"
PORT=${PORT:-8080}

# Print header
print_header() {
    echo ""
    echo -e "${CYAN}╔════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}  ${YELLOW}$PROJECT_NAME${NC} - Development Server                   ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}  Version: $VERSION                                           ${CYAN}║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# Check development status
check_status() {
    echo -e "${BLUE}📊 Development Status${NC}"
    echo -e "${BLUE}─────────────────────${NC}"

    # Count files
    HTML_COUNT=$(find . -maxdepth 1 -name "*.html" | wc -l)
    JS_COUNT=$(find . -maxdepth 1 -name "*.js" | wc -l)
    CSS_COUNT=$(find . -maxdepth 1 -name "*.css" | wc -l)
    JSX_COUNT=$(find . -maxdepth 1 -name "*.jsx" | wc -l)

    echo -e "  HTML pages:    ${GREEN}$HTML_COUNT${NC}"
    echo -e "  JavaScript:    ${GREEN}$JS_COUNT${NC}"
    echo -e "  Stylesheets:   ${GREEN}$CSS_COUNT${NC}"
    echo -e "  React (JSX):   ${GREEN}$JSX_COUNT${NC}"

    # Total lines of code
    TOTAL_LINES=$(wc -l ./*.html ./*.js ./*.css ./*.jsx 2>/dev/null | tail -1 | awk '{print $1}')
    echo -e "  Total lines:   ${GREEN}$TOTAL_LINES${NC}"
    echo ""

    # Roadmap status
    echo -e "${BLUE}🗺️  Roadmap Status${NC}"
    echo -e "${BLUE}─────────────────────${NC}"
    echo -e "  ${GREEN}✓${NC} Mockup v1 (dark theme)"
    echo -e "  ${GREEN}✓${NC} Mockup v2 (light theme)"
    echo -e "  ${GREEN}✓${NC} Clickable prototype"
    echo -e "  ${GREEN}✓${NC} Theme toggle (light/dark)"
    echo -e "  ${GREEN}✓${NC} Language support (SV/EN)"
    echo -e "  ${YELLOW}○${NC} PocketBase integration"
    echo -e "  ${YELLOW}○${NC} Stripe Connect integration"
    echo -e "  ${YELLOW}○${NC} Beta launch"
    echo ""
}

# List all pages
list_pages() {
    echo -e "${BLUE}📄 Available Pages${NC}"
    echo -e "${BLUE}─────────────────────${NC}"

    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/index.html"
    echo -e "    Landing page / Homepage"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/hotel-dashboard.html"
    echo -e "    Hotel dashboard (logged in)"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/influencer-dashboard.html"
    echo -e "    Influencer dashboard (logged in)"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/find-hotels.html"
    echo -e "    Hotel search/discovery"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/profile.html"
    echo -e "    Profile view (hotel/influencer)"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/hotel-profile.html"
    echo -e "    Hotel profile page"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/content-studio.html"
    echo -e "    AI content creation tools"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/create-proposal.html"
    echo -e "    Create collaboration proposal"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/deal-flow.html"
    echo -e "    Deal/collaboration workflow"
    echo ""
    echo -e "  ${GREEN}→${NC} http://localhost:$PORT/review-delivery.html"
    echo -e "    Review delivered content"
    echo ""
}

# Check for available server
find_server() {
    if command -v python3 &> /dev/null; then
        echo "python3"
    elif command -v python &> /dev/null; then
        echo "python"
    elif command -v php &> /dev/null; then
        echo "php"
    elif command -v npx &> /dev/null; then
        echo "npx"
    else
        echo "none"
    fi
}

# Start development server
start_server() {
    SERVER=$(find_server)

    echo -e "${BLUE}🚀 Starting Development Server${NC}"
    echo -e "${BLUE}───────────────────────────────${NC}"

    case $SERVER in
        python3)
            echo -e "  Using: ${GREEN}Python 3 HTTP Server${NC}"
            echo -e "  URL:   ${CYAN}http://localhost:$PORT${NC}"
            echo ""
            echo -e "${YELLOW}Press Ctrl+C to stop the server${NC}"
            echo ""
            python3 -m http.server $PORT
            ;;
        python)
            echo -e "  Using: ${GREEN}Python SimpleHTTPServer${NC}"
            echo -e "  URL:   ${CYAN}http://localhost:$PORT${NC}"
            echo ""
            echo -e "${YELLOW}Press Ctrl+C to stop the server${NC}"
            echo ""
            python -m SimpleHTTPServer $PORT
            ;;
        php)
            echo -e "  Using: ${GREEN}PHP Built-in Server${NC}"
            echo -e "  URL:   ${CYAN}http://localhost:$PORT${NC}"
            echo ""
            echo -e "${YELLOW}Press Ctrl+C to stop the server${NC}"
            echo ""
            php -S localhost:$PORT
            ;;
        npx)
            echo -e "  Using: ${GREEN}npx serve${NC}"
            echo -e "  URL:   ${CYAN}http://localhost:$PORT${NC}"
            echo ""
            echo -e "${YELLOW}Press Ctrl+C to stop the server${NC}"
            echo ""
            npx serve -l $PORT
            ;;
        *)
            echo -e "${RED}Error: No suitable server found.${NC}"
            echo -e "Please install one of: python3, python, php, or node/npx"
            exit 1
            ;;
    esac
}

# Validate HTML files
validate_files() {
    echo -e "${BLUE}🔍 Validating Files${NC}"
    echo -e "${BLUE}─────────────────────${NC}"

    ERRORS=0

    for file in *.html; do
        if [ -f "$file" ]; then
            # Check for DOCTYPE
            if grep -q "<!DOCTYPE html>" "$file"; then
                DOCTYPE="${GREEN}✓${NC}"
            else
                DOCTYPE="${RED}✗${NC}"
                ((ERRORS++))
            fi

            # Check for viewport meta
            if grep -q "viewport" "$file"; then
                VIEWPORT="${GREEN}✓${NC}"
            else
                VIEWPORT="${YELLOW}○${NC}"
            fi

            # Check for shared.js or inline scripts
            if grep -q "shared.js\|<script>" "$file"; then
                JS="${GREEN}✓${NC}"
            else
                JS="${YELLOW}○${NC}"
            fi

            # Check for styles.css or inline styles
            if grep -q "styles.css\|<style>" "$file"; then
                CSS="${GREEN}✓${NC}"
            else
                CSS="${YELLOW}○${NC}"
            fi

            echo -e "  $file"
            echo -e "    DOCTYPE: $DOCTYPE  Viewport: $VIEWPORT  JS: $JS  CSS: $CSS"
        fi
    done

    echo ""
    if [ $ERRORS -eq 0 ]; then
        echo -e "  ${GREEN}All files validated successfully!${NC}"
    else
        echo -e "  ${RED}Found $ERRORS error(s)${NC}"
    fi
    echo ""
}

# Git status
git_status() {
    echo -e "${BLUE}📦 Git Status${NC}"
    echo -e "${BLUE}─────────────────────${NC}"

    if [ -d ".git" ]; then
        BRANCH=$(git branch --show-current 2>/dev/null)
        COMMITS=$(git rev-list --count HEAD 2>/dev/null)
        LAST_COMMIT=$(git log -1 --format="%h - %s" 2>/dev/null)

        echo -e "  Branch:      ${GREEN}$BRANCH${NC}"
        echo -e "  Commits:     ${GREEN}$COMMITS${NC}"
        echo -e "  Last commit: ${CYAN}$LAST_COMMIT${NC}"

        # Check for uncommitted changes
        if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
            echo -e "  Status:      ${YELLOW}Uncommitted changes${NC}"
        else
            echo -e "  Status:      ${GREEN}Clean${NC}"
        fi
    else
        echo -e "  ${YELLOW}Not a git repository${NC}"
    fi
    echo ""
}

# Show help
show_help() {
    echo "Usage: ./dev.sh [command]"
    echo ""
    echo "Commands:"
    echo "  start     Start development server (default)"
    echo "  status    Show development status"
    echo "  pages     List all available pages"
    echo "  validate  Validate HTML files"
    echo "  git       Show git status"
    echo "  all       Show all info without starting server"
    echo "  help      Show this help message"
    echo ""
    echo "Environment variables:"
    echo "  PORT      Server port (default: 8080)"
    echo ""
    echo "Examples:"
    echo "  ./dev.sh              # Start server on port 8080"
    echo "  PORT=3000 ./dev.sh    # Start server on port 3000"
    echo "  ./dev.sh status       # Show development status"
    echo "  ./dev.sh all          # Show all info"
    echo ""
}

# Main
main() {
    cd "$(dirname "$0")" || exit 1

    case "${1:-start}" in
        start)
            print_header
            check_status
            list_pages
            start_server
            ;;
        status)
            print_header
            check_status
            ;;
        pages)
            print_header
            list_pages
            ;;
        validate)
            print_header
            validate_files
            ;;
        git)
            print_header
            git_status
            ;;
        all)
            print_header
            check_status
            git_status
            validate_files
            list_pages
            ;;
        help|--help|-h)
            print_header
            show_help
            ;;
        *)
            echo -e "${RED}Unknown command: $1${NC}"
            echo ""
            show_help
            exit 1
            ;;
    esac
}

main "$@"
