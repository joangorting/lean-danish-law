import DkLaw.Basic

namespace DkLaw.D.B20220117305
open DkLaw

def law : Law :=
  ⟨"B20220117305", "/eli/lta/2022/1173", "BEKH",
   "Bekendtgørelse om indsendelse af meddelelse og oplysninger i henhold til aktieavancebeskatningslovens § 19 B, stk. 4 og 6", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 7", "5", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 5", "1", 4⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220117305
