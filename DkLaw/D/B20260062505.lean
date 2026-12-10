import DkLaw.Basic

namespace DkLaw.D.B20260062505
open DkLaw

def law : Law :=
  ⟨"B20260062505", "/eli/lta/2026/625", "BEKH",
   "Bekendtgørelse om udpegning af drikkevandsressourcer", "Udpegningsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260062505
