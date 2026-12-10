import DkLaw.Basic

namespace DkLaw.D.B20200097905
open DkLaw

def law : Law :=
  ⟨"B20200097905", "/eli/lta/2020/979", "BEKH",
   "Bekendtgørelse om forbud mod visse former for fiskeri i nærmere afgrænsede områder i Kattegat og nordlige del af Øresund", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "3", 0⟩, ⟨"§ 1", "5", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 4", "2", 2⟩, ⟨"§ 4", "3", 3⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200097905
