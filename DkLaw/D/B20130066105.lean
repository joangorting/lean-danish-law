import DkLaw.Basic

namespace DkLaw.D.B20130066105
open DkLaw

def law : Law :=
  ⟨"B20130066105", "/eli/lta/2013/661", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udpegning af bemyndigede organer m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130066105
