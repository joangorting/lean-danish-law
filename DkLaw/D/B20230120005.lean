import DkLaw.Basic

namespace DkLaw.D.B20230120005
open DkLaw

def law : Law :=
  ⟨"B20230120005", "/eli/lta/2023/1200", "BEKH",
   "Bekendtgørelse for Færøerne om anmeldelsespligtige sundhedsvidenskabelige og sundhedsdatavidenskabelige forskningsprojekter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 2", "5", 2⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 11", "15", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 16, stk. 3", "17", 2⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 20, stk. 3", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230120005
