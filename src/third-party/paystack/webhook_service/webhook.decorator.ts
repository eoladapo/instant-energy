export const EventName = (name: string) => {
  return (target: Function) => {
    Reflect.defineMetadata('event_name', name, target.prototype);
  };
};
