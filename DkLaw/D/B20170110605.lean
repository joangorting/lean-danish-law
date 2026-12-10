import DkLaw.Basic

namespace DkLaw.D.B20170110605
open DkLaw

def law : Law :=
  ⟨"B20170110605", "/eli/lta/2017/1106", "BEKH",
   "Bekendtgørelse om vurdering af virkningerne på miljøet (VVM), konsekvensvurdering vedrørende Natura 2000-områder og beskyttelse af visse dyre- og plantearter i forbindelse med ændringer eller udvidels", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "22", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 3, stk. 2", "22", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "22", 0⟩, ⟨"§ 4, stk. 2", "22", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "22", 0⟩, ⟨"§ 5, stk. 3", "22", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 5", "22", 0⟩, ⟨"§ 6, stk. 1", "22", 0⟩, ⟨"§ 6, stk. 2", "22", 0⟩, ⟨"§ 6, stk. 3", "22", 0⟩, ⟨"§ 6, stk. 3", "20", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "22", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 3", "22", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "22", 0⟩, ⟨"§ 10, stk. 2", "22", 0⟩, ⟨"§ 11, stk. 1", "22", 0⟩, ⟨"§ 11, stk. 1", "9", 1⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15", "3", 1⟩, ⟨"§ 15", "8", 2⟩, ⟨"§ 15", "16", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 17, stk. 1", "3", 1⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 17, stk. 2", "3", 1⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 2", "17", 0⟩, ⟨"§ 18, stk. 3", "17", 0⟩, ⟨"§ 19, stk. 1", "3", 1⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 2", "22", 0⟩, ⟨"§ 19, stk. 3", "22", 0⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 19, stk. 5", "14", 0⟩, ⟨"§ 20", "22", 0⟩, ⟨"§ 21, stk. 1", "2", 1⟩, ⟨"§ 21, stk. 1", "3", 2⟩, ⟨"§ 21, stk. 1", "9", 1⟩, ⟨"§ 21, stk. 1", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170110605
