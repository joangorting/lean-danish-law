import DkLaw.Basic

namespace DkLaw.D.B20110125105
open DkLaw

def law : Law :=
  ⟨"B20110125105", "/eli/lta/2011/1251", "BEKH",
   "Bekendtgørelse om støtte til folkeoplysende voksenundervisning og frivilligt folkeoplysende foreningsarbejde", "Folkeoplysningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "5", 3⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 2", "2", 2⟩, ⟨"§ 8, stk. 4", "2", 2⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 117⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "12", 1⟩, ⟨"§ 16, stk. 1", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 235⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "15", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 1", "§ 12, stk. 117", "stk_out_of_range"⟩, ⟨"§ 16, stk. 1", "§ 15, stk. 235", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110125105
