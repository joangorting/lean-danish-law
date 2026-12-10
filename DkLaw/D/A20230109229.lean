import DkLaw.Basic

namespace DkLaw.D.A20230109229
open DkLaw

def law : Law :=
  ⟨"A20230109229", "/eli/lta/2023/1092", "LBKH",
   "Bekendtgørelse af lov om opkrævning af underholdsbidrag", "Bidragsopkrævningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ (.node .leaf "11" ⟨"repealed", 0, []⟩ .leaf)) "12" ⟨"repealed", 0, []⟩ (.node (.node .leaf "13" ⟨"repealed", 0, []⟩ .leaf) "14" ⟨"repealed", 0, []⟩ (.node .leaf "15" ⟨"repealed", 0, []⟩ .leaf))) "16" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "17" ⟨"repealed", 0, []⟩ .leaf) "18" ⟨"repealed", 0, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "21 a" ⟨"repealed", 0, []⟩ .leaf)))) "22" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"repealed", 0, []⟩ .leaf) "23 a" ⟨"active", 4, []⟩ (.node .leaf "23 b" ⟨"active", 1, []⟩ .leaf)) "23 c" ⟨"active", 4, []⟩ (.node (.node .leaf "23 d" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "4" ⟨"repealed", 0, []⟩ .leaf) "5" ⟨"repealed", 0, []⟩ (.node .leaf "6" ⟨"repealed", 0, []⟩ .leaf)) "7" ⟨"repealed", 0, []⟩ (.node (.node .leaf "8" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"repealed", 0, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 3", "23 a", 3⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21, stk. 1", "19", 2⟩, ⟨"§ 23 a, stk. 3", "2", 3⟩, ⟨"§ 23 a, stk. 3", "20", 0⟩, ⟨"§ 23 b", "2", 2⟩, ⟨"§ 23 b", "1", 2⟩, ⟨"§ 23 b", "20", 0⟩, ⟨"§ 23 c, stk. 1", "20", 0⟩, ⟨"§ 23 c, stk. 2", "23 c", 1⟩, ⟨"§ 23 c, stk. 3", "23 c", 2⟩, ⟨"§ 23 d", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230109229
