import DkLaw.Basic

namespace DkLaw.D.B20140150505
open DkLaw

def law : Law :=
  ⟨"B20140150505", "/eli/lta/2014/1505", "BEKH",
   "Bekendtgørelse om garantibidrag og tarif i 2015 i Arbejdsmarkedets Tillægspension", "Tarifbekendtgørelse ATP 2015",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 6", "2", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140150505
