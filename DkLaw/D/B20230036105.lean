import DkLaw.Basic

namespace DkLaw.D.B20230036105
open DkLaw

def law : Law :=
  ⟨"B20230036105", "/eli/lta/2023/361", "BEKH",
   "Bekendtgørelse om syn og certificering af handelsskibe i henhold til FN’s Internationale Arbejdsorganisations konvention om søfarendes arbejdsforhold (MLC)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 12, stk. 2", "9", 1⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 13, stk. 1", "13", 3⟩, ⟨"§ 13, stk. 1", "13", 4⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 2", "9", 0⟩, ⟨"§ 16, stk. 1", "6", 1⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 1", "13", 2⟩, ⟨"§ 17, stk. 1", "13", 3⟩, ⟨"§ 17, stk. 1", "13", 4⟩, ⟨"§ 17, stk. 1", "14", 1⟩, ⟨"§ 17, stk. 1", "10", 2⟩, ⟨"§ 17, stk. 2", "10", 2⟩, ⟨"§ 17, stk. 2", "9", 0⟩, ⟨"§ 20, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 1", "20", 2⟩, ⟨"§ 22, stk. 1", "5", 0⟩, ⟨"§ 22, stk. 1", "7", 0⟩, ⟨"§ 22, stk. 2", "10", 1⟩, ⟨"§ 22, stk. 2", "20", 0⟩, ⟨"§ 22, stk. 2", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230036105
