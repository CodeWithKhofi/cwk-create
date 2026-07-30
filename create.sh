#!/usr/bin/env bash
create_project(){
    # Project name
    echo " 🚀 Welcome to CWK Create"
    echo "Hello, dev! please provide a name for the project"
    sleep 0.5
    read -r project_name
    echo "creating project...."
    sleep 1
    project_path="$HOME/Desktop/$project_name"
    mkdir -p "$project_path"
    status_check=$?
    if [ $status_check -eq 0 ]; then
        echo "✅ Project ($project_name) has been created successfully!"
        echo ""
        echo "Project Directory: $(basename "$project_path")"
    else
        echo "❌ Failed to create project!"
        exit 1
    fi
}
create_asset_folder(){
    assets_folder="$project_path/assets"
    mkdir -p "$assets_folder"
    echo "$(basename "$assets_folder") folder created!"
    echo ""
}

create_css_folder(){
    css_folder="$project_path/css"
    mkdir -p "$css_folder"
    echo "$(basename "$css_folder") created!"
    sleep 1
    echo "creating the stylesheet..."
    sleep 0.5
    stylesheet="$project_path/css/style.css"
    touch "$stylesheet"
    echo "$(basename "$stylesheet") created successfully!"
    echo ""

}

create_javascript_folder(){
    js_folder="$project_path/js"
    mkdir -p "$js_folder"
    echo "$(basename "$js_folder") folder created!"
    sleep 1
    echo "creating the JavaScript file..."
    sleep 0.5
    javascript="$project_path/js/script.js"
    touch "$javascript"
    echo "$(basename "$javascript") created successfully!"
    echo ""
}

create_html_file(){
    html_file="$project_path/index.html"
    echo "creating the html file..."
    sleep 0.5
    touch "$html_file"
    echo "$(basename "$html_file") created successfully!"
    echo ""
}

initialize_git(){
    echo "Initializing git..."
    sleep 1
    cd "$project_path"
    output=$(git init 2>&1)
    status_check="$?"
    if [ $status_check -eq 0 ]; then
        echo "Git initialized successfully"

    else
        echo "$output"
    fi
}
# create_html_css_js(){}
create_project 
create_asset_folder
create_css_folder
create_javascript_folder
create_html_file
initialize_git
