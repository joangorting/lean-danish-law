import DkLaw.Basic

namespace DkLaw.D.B20090022605
open DkLaw

def law : Law :=
  ⟨"B20090022605", "/eli/lta/2009/226", "BEKH",
   "Bekendtgørelse om transport og underretning ved markedsføring af genetisk modificerede organismer godkendt til markedsføring i et andet land inden for EU", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "12", 0⟩, ⟨"§ 4", "17", 0⟩, ⟨"§ 4", "9", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 9, stk. 1", "17", 0⟩, ⟨"§ 9, stk. 2", "12", 0⟩, ⟨"§ 9, stk. 2", "17", 0⟩, ⟨"§ 9, stk. 2", "19", 0⟩, ⟨"§ 10", "12", 0⟩, ⟨"§ 10", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090022605
