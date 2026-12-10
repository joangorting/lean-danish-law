import DkLaw.Basic

namespace DkLaw.D.B20150996405
open DkLaw

def law : Law :=
  ⟨"B20150996405", "/eli/retsinfo/2015/9964", "BEKH",
   "Bestemmelser om ophævelse af bestemmelser om gennemførelse af Kommissionens afgørelse 2011/275/EU om en teknisk specifikation for interoperabilitet gældende for delsystemet Infrastruktur i det transeu", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150996405
