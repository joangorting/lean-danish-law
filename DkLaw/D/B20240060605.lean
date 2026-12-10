import DkLaw.Basic

namespace DkLaw.D.B20240060605
open DkLaw

def law : Law :=
  ⟨"B20240060605", "/eli/lta/2024/606", "BEKH",
   "Bekendtgørelse om ibrugtagning af domstolenes skifteportal i sager om tvangsopløsning af kapitalselskaber, erhvervsdrivende fonde og virksomheder med begrænset ansvar", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240060605
