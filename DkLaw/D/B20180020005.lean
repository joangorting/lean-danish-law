import DkLaw.Basic

namespace DkLaw.D.B20180020005
open DkLaw

def law : Law :=
  ⟨"B20180020005", "/eli/lta/2018/200", "BEKH",
   "Bekendtgørelse om betingelser for Tempo 100-kørsel med bus", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 8, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 3⟩, ⟨"§ 3, stk. 3", "7", 0⟩, ⟨"§ 3, stk. 3", "6", 2⟩, ⟨"§ 3, stk. 4", "7", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 5", "4", 3⟩, ⟨"§ 3, stk. 5", "8", 2⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 7, stk. 2", "6", 2⟩, ⟨"§ 7, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 5", "3", 3⟩, ⟨"§ 7, stk. 7", "7", 3⟩, ⟨"§ 7, stk. 8", "7", 3⟩, ⟨"§ 7, stk. 8", "7", 4⟩, ⟨"§ 7, stk. 8", "7", 5⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "4", 3⟩, ⟨"§ 8, stk. 3", "5", 0⟩, ⟨"§ 8, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 3", "4", 3⟩, ⟨"§ 10, stk. 2", "6", 2⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180020005
