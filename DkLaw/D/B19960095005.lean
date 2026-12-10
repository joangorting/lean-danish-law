import DkLaw.Basic

namespace DkLaw.D.B19960095005
open DkLaw

def law : Law :=
  ⟨"B19960095005", "/eli/lta/1996/950", "BEKH",
   "Bekendtgørelse om Det Grønlandske Kriminalforsorgsnævns kompetence til at træffe afgørelse om tilbageførsel af dømte til anstalt i Danmark", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960095005
