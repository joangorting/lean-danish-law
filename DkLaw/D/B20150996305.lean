import DkLaw.Basic

namespace DkLaw.D.B20150996305
open DkLaw

def law : Law :=
  ⟨"B20150996305", "/eli/retsinfo/2015/9963", "BEKH",
   "Bestemmelser om ophævelse af bestemmelser om gennemførelse af Kommissionens afgørelse 2011/274/EU om en teknisk specifikation for interoperabilitet gældende for delsystemet Energi i det transeuropæisk", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150996305
