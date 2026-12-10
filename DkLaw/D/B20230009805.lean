import DkLaw.Basic

namespace DkLaw.D.B20230009805
open DkLaw

def law : Law :=
  ⟨"B20230009805", "/eli/lta/2023/98", "BEKH",
   "Bekendtgørelse om anmeldelse og registrering af digitale standard bogføringssystemer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "2", 2⟩, ⟨"§ 8, stk. 1", "2", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 15", "5", 0⟩, ⟨"§ 18", "15", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 19, stk. 2", "1", 0⟩, ⟨"§ 19, stk. 2", "8", 0⟩, ⟨"§ 19, stk. 2", "9", 0⟩, ⟨"§ 19, stk. 3", "14", 1⟩, ⟨"§ 19, stk. 3", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230009805
