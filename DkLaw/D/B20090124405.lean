import DkLaw.Basic

namespace DkLaw.D.B20090124405
open DkLaw

def law : Law :=
  ⟨"B20090124405", "/eli/lta/2009/1244", "BEKH",
   "Bekendtgørelse om karakterskala og anden bedømmelse ved visse uddannelsesinstitutioner under Kulturministeriet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 2", "14", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 18, stk. 1", "17", 2⟩, ⟨"§ 18, stk. 1", "17", 3⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 20", "11", 2⟩, ⟨"§ 20", "14", 0⟩, ⟨"§ 20", "15", 3⟩, ⟨"§ 20", "15", 4⟩, ⟨"§ 20", "16", 1⟩, ⟨"§ 20", "16", 2⟩, ⟨"§ 20", "16", 3⟩, ⟨"§ 20", "16", 4⟩, ⟨"§ 20", "17", 1⟩, ⟨"§ 20", "17", 2⟩, ⟨"§ 20", "17", 3⟩, ⟨"§ 20", "18", 2⟩, ⟨"§ 24, stk. 1", "17", 2⟩, ⟨"§ 24, stk. 1", "17", 3⟩, ⟨"§ 24, stk. 3", "22", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090124405
