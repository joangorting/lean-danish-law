import DkLaw.Basic

namespace DkLaw.D.B20170097105
open DkLaw

def law : Law :=
  ⟨"B20170097105", "/eli/lta/2017/971", "BEKH",
   "Bekendtgørelse om etablering af lokale naturråd", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 3", "2", 2⟩, ⟨"§ 5, stk. 3", "2", 3⟩, ⟨"§ 5, stk. 3", "4", 3⟩, ⟨"§ 6, stk. 2", "2", 2⟩, ⟨"§ 6, stk. 2", "2", 3⟩, ⟨"§ 6, stk. 3", "2", 2⟩, ⟨"§ 6, stk. 3", "2", 3⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 1", "2", 3⟩, ⟨"§ 7, stk. 2", "11 a", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 2", "§ 11 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170097105
