import DkLaw.Basic

namespace DkLaw.D.B19890069705
open DkLaw

def law : Law :=
  ⟨"B19890069705", "/eli/lta/1989/697", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fredning af fuglelivet på Nibe Mølledam og havneareal m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890069705
