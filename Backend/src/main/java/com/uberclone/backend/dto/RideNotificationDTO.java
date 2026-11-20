
package com.uberclone.backend.dto;

import com.uberclone.backend.model.Ride;

public class RideNotificationDTO {

    private String id;
    private String userId;
    private String pickup;
    private String destination;
    private Integer fare;
    private String status;

    public RideNotificationDTO(Ride ride) {
        this.id = ride.getId();
        this.userId = ride.getUserId();
        this.pickup = ride.getPickup();
        this.destination = ride.getDestination();
        this.fare = ride.getFare();
        this.status = ride.getStatus();
    }

    public String getId() {
        return id;
    }

    public String getUserId() {
        return userId;
    }

    public String getPickup() {
        return pickup;
    }

    public String getDestination() {
        return destination;
    }

    public Integer getFare() {
        return fare;
    }

    public String getStatus() {
        return status;
    }
}
