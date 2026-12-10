import DkLaw.Basic

namespace DkLaw.D.B20200094505
open DkLaw

def law : Law :=
  ⟨"B20200094505", "/eli/lta/2020/945", "BEKH",
   "Bekendtgørelse om forsyning af tv og on demand audiovisuelle medietjenester med overliggende indslag til kommercielle formål m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200094505
