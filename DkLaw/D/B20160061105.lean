import DkLaw.Basic

namespace DkLaw.D.B20160061105
open DkLaw

def law : Law :=
  ⟨"B20160061105", "/eli/lta/2016/611", "BEKH",
   "Bekendtgørelse om indberetning af tobaksvarer og urtebaserede rygeprodukter samt anmeldelse af nye kategorier af tobaksvarer m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "11", 3⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "13", 1⟩, ⟨"§ 13", "13", 2⟩, ⟨"§ 14, stk. 2", "19", 1⟩, ⟨"§ 15", "14", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "19", 1⟩, ⟨"§ 17", "16", 1⟩, ⟨"§ 17", "16", 2⟩, ⟨"§ 19, stk. 1", "14", 1⟩, ⟨"§ 19, stk. 1", "16", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "18", 0⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 3", "14", 3⟩, ⟨"§ 20, stk. 3", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13", "§ 13, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160061105
