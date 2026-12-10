import DkLaw.Basic

namespace DkLaw.D.B20180094005
open DkLaw

def law : Law :=
  ⟨"B20180094005", "/eli/lta/2018/940", "BEKH",
   "Bekendtgørelse om særlige foranstaltninger til nedbringelse af antibiotikaforbruget i svinebesætninger", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "7", 3⟩, ⟨"§ 9", "7", 1⟩, ⟨"§ 9", "7", 3⟩, ⟨"§ 10", "2", 1⟩, ⟨"§ 10", "2", 2⟩, ⟨"§ 10", "3", 1⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "7", 1⟩, ⟨"§ 10", "7", 3⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 1", "2", 4⟩, ⟨"§ 12, stk. 1", "4", 2⟩, ⟨"§ 12, stk. 1", "4", 3⟩, ⟨"§ 12, stk. 1", "4", 4⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "2", 2⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180094005
