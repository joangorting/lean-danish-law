import DkLaw.Basic

namespace DkLaw.D.A19220019630
open DkLaw

def law : Law :=
  ⟨"A19220019630", "/eli/lta/1922/196", "LOVH",
   "Lov om Anlæg af Havdige fra Vester Vedsted i Ribe Amt til Søndernæs i Tønder Amt (* 1) (* 2)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19220019630
