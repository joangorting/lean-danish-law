import DkLaw.Basic

namespace DkLaw.D.B20160036605
open DkLaw

def law : Law :=
  ⟨"B20160036605", "/eli/lta/2016/366", "BEKH",
   "Bekendtgørelse om bistandsværger beskikket i medfør af kriminallov for Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 3", "359", 1⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12", "9", 3⟩, ⟨"§ 12", "10", 2⟩, ⟨"§ 17, stk. 3", "2", 0⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 5", "17", 2⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 1", "18", 1⟩, ⟨"§ 20, stk. 1", "18", 2⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 2", "18", 2⟩, ⟨"§ 20, stk. 2", "18", 3⟩, ⟨"§ 20, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 4", "18", 1⟩, ⟨"§ 20, stk. 4", "18", 2⟩, ⟨"§ 20, stk. 4", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 3", "§ 359", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160036605
