import DkLaw.Basic

namespace DkLaw.D.B20170127505
open DkLaw

def law : Law :=
  ⟨"B20170127505", "/eli/lta/2017/1275", "BEKH",
   "Bekendtgørelse om forhandling af håndkøbslægemidler fra håndkøbsudsalg", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 9, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 1", "3", 1⟩, ⟨"§ 17, stk. 1", "3", 2⟩, ⟨"§ 17, stk. 1", "3", 3⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 1", "9", 2⟩, ⟨"§ 17, stk. 1", "9", 3⟩, ⟨"§ 17, stk. 1", "9", 4⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 1", "14", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170127505
