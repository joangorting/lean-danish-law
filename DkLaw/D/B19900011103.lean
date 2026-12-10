import DkLaw.Basic

namespace DkLaw.D.B19900011103
open DkLaw

def law : Law :=
  ⟨"B19900011103", "/eli/lta/1990/111", "ANDH",
   "Anordning om udmøntning af skillemønt i anledning af Hendes Majestæt Dronning Margrethes 50 års fødselsdag den 16. april 1990", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900011103
