import DkLaw.Basic

namespace DkLaw.D.B20230052005
open DkLaw

def law : Law :=
  ⟨"B20230052005", "/eli/lta/2023/520", "BEKH",
   "Bekendtgørelse om pulje til medfinansiering af trafiksikkerhedsmæssige forbedringer på det kommunale vejnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 1", "7", 3⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 3", "9", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 5", "12", 0⟩, ⟨"§ 9, stk. 7", "10", 0⟩, ⟨"§ 9, stk. 7", "11", 0⟩, ⟨"§ 10", "9", 7⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 13", "9", 1⟩, ⟨"§ 14, stk. 2", "9", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230052005
