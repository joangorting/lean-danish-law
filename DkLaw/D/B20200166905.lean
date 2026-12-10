import DkLaw.Basic

namespace DkLaw.D.B20200166905
open DkLaw

def law : Law :=
  ⟨"B20200166905", "/eli/lta/2020/1669", "BEKH",
   "Bekendtgørelse om delegation af social- og indenrigsministerens beføjelser efter akt nr. 128 af 2. april 2020, akt nr. 164 af 14. maj 2020, akt nr. 169 af 14. maj 2020, akt nr. 205 af 11. juni 2020, a", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200166905
