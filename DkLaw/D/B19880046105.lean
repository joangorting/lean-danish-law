import DkLaw.Basic

namespace DkLaw.D.B19880046105
open DkLaw

def law : Law :=
  ⟨"B19880046105", "/eli/lta/1988/461", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udøvelse af markedsstabiliserende foranstaltninger inden for frugt- og grønsagssektoren samt garantiordning i forbindelse hermed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880046105
