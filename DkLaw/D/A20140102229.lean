import DkLaw.Basic

namespace DkLaw.D.A20140102229
open DkLaw

def law : Law :=
  ⟨"A20140102229", "/eli/lta/2014/1022", "LBKH",
   "Bekendtgørelse af lov om Fonden for Forebyggelse og Fastholdelse", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"repealed", 0, []⟩ .leaf))) "18" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"repealed", 0, []⟩ (.node .leaf "21" ⟨"repealed", 0, []⟩ .leaf)) "22" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "24 a" ⟨"active", 4, []⟩ (.node .leaf "25" ⟨"repealed", 0, []⟩ .leaf)))) "26" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"repealed", 0, []⟩ .leaf) "28" ⟨"repealed", 0, []⟩ .leaf) "29" ⟨"repealed", 0, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 4, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "4" ⟨"repealed", 0, []⟩ .leaf) "4 a" ⟨"repealed", 0, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"repealed", 0, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 14, stk. 1", "3", 2⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 33, stk. 4", "33", 2⟩, ⟨"§ 33, stk. 4", "33", 3⟩, ⟨"§ 34, stk. 2", "24", 2⟩, ⟨"§ 35, stk. 2", "3", 0⟩, ⟨"§ 35, stk. 2", "5", 0⟩, ⟨"§ 35, stk. 2", "25", 0⟩, ⟨"§ 35, stk. 2", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 35, stk. 2", "§ 25", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140102229
