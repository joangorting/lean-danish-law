import DkLaw.Basic

namespace DkLaw.D.B20210217005
open DkLaw

def law : Law :=
  ⟨"B20210217005", "/eli/lta/2021/2170", "BEKH",
   "Bekendtgørelse om delegation af forsvarsministerens beføjelser efter lov om institutioner for erhvervsrettet uddannelse til Forsvarskommandoen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210217005
