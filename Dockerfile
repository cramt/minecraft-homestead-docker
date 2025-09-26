FROM ubuntu AS downloader
WORKDIR /app
RUN apt update -y && apt install curl unzip -y
RUN curl "https://drive.usercontent.google.com/download?id=1bcMYOW-jeu0T29HeofGevsdrVOnNUqSe&export=download&authuser=0&confirm=t&uuid=37cfd252-6e12-42d4-bdbf-c68496a6dd51&at=AN8xHooOdHgCygrbQPS_2mlCsdCl%3A1758910965274" --output pack.zip
RUN unzip pack.zip
RUN rm -rf pack.zip
RUN echo "eula=true" >> eula.txt
RUN sed -i -e 's/RESTART=true/RESTART=false/g' variables.txt
RUN sed -i -e 's/WAIT_FOR_USER_INPUT=true/WAIT_FOR_USER_INPUT=false/g' variables.txt

FROM eclipse-temurin:17
COPY ./entrypoint.sh /entrypoint.sh
COPY --from=downloader /app/ /app/
RUN chmod +x /app/start.sh
CMD ["/entrypoint.sh"]
