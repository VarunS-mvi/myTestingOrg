import { LightningElement, api } from 'lwc';

export default class Child2Parent extends LightningElement {
    @api accIndustry;
    firstName = '';
    lastName = '';
    fullName = '';
    handleInputChange(event) {
        const field = event.target.dataset.name;
        const value = event.target.value;
        this[field] = value;
    }
    handleClick() {
        this.fullName = `${this.firstName} ${this.lastName}`;
    }
}
