import DkLaw.Basic

namespace DkLaw.D.A20170078629
open DkLaw

def law : Law :=
  ⟨"A20170078629", "/eli/lta/2017/786", "LBKH",
   "Bekendtgørelse af lov om pædagogikum i de gymnasiale uddannelser", "Pædagogikumloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "16 a" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf)) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "18 a" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "2", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "16 a", 1⟩, ⟨"§ 16 a, stk. 2", "16 a", 1⟩, ⟨"§ 16 a, stk. 3", "16 a", 1⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 25, stk. 2", "1", 0⟩, ⟨"§ 25, stk. 2", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170078629
