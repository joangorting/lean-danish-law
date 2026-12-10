import DkLaw.Basic

namespace DkLaw.D.B20240099305
open DkLaw

def law : Law :=
  ⟨"B20240099305", "/eli/lta/2024/993", "BEKH",
   "Bekendtgørelse om fælles dataansvar i forbindelse med administration af digitale lægeattester", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240099305
