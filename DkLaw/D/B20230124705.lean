import DkLaw.Basic

namespace DkLaw.D.B20230124705
open DkLaw

def law : Law :=
  ⟨"B20230124705", "/eli/lta/2023/1247", "BEKH",
   "Bekendtgørelse om bekæmpelse af salmonella i rugeægsproducerende høns og kalkuner samt opdræt hertil", "Rugeægsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7", "6", 1⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 2", "5", 1⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 2", "9", 2⟩, ⟨"§ 12, stk. 1", "5", 1⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 12, stk. 1", "14", 2⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "5", 1⟩, ⟨"§ 16, stk. 1", "5", 3⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 16, stk. 2", "12", 1⟩, ⟨"§ 16, stk. 3", "12", 1⟩, ⟨"§ 18, stk. 1", "10", 3⟩, ⟨"§ 18, stk. 1", "14", 3⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 1", "16", 5⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 1", "3", 0⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "8", 2⟩, ⟨"§ 20, stk. 1", "11", 1⟩, ⟨"§ 20, stk. 1", "11", 2⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "16", 5⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 1", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230124705
