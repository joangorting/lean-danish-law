import DkLaw.Basic

namespace DkLaw.D.B19890031005
open DkLaw

def law : Law :=
  ⟨"B19890031005", "/eli/lta/1989/310", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Energibesparende foranstaltninger i bygninger)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890031005
