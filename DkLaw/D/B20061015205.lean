import DkLaw.Basic

namespace DkLaw.D.B20061015205
open DkLaw

def law : Law :=
  ⟨"B20061015205", "/eli/retsinfo/2006/10152", "BEKH",
   "Meddelelser fra Søfartssstyrelsen D, skibes bygning og udstyr m v, passagerskibe i national fart, kapitel XI, særlige tiltaq til fremme af maritim sikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20061015205
