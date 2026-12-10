import DkLaw.Basic

namespace DkLaw.D.B20200017905
open DkLaw

def law : Law :=
  ⟨"B20200017905", "/eli/lta/2020/179", "BEKH",
   "Bekendtgørelse for Færøerne om ændring af liste A til anordning om ikrafttræden for Færøerne af lov om foranstaltninger mod smitsomme sygdomme og andre overførbare sygdomme", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200017905
