import DkLaw.Basic

namespace DkLaw.D.B20070138605
open DkLaw

def law : Law :=
  ⟨"B20070138605", "/eli/lta/2007/1386", "BEKH",
   "Bekendtgørelse for Færøerne om opløsning af erhvervsdrivende fonde (likvidation, konkurs, tvangsopløsning og fusion) (Opløsningsbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 10, stk. 2", "12", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 1", "11", 2⟩, ⟨"§ 14, stk. 1", "14", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 4", "14", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 5", "18", 2⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20, stk. 1", "14", 1⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 1", "14", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 21, stk. 3", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070138605
