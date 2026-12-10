import DkLaw.Basic

namespace DkLaw.D.B20240143505
open DkLaw

def law : Law :=
  ⟨"B20240143505", "/eli/lta/2024/1435", "BEKH",
   "Bekendtgørelse om regulering af ringdue, grågås, bramgås og canadagås i Dragør og Tårnby Kommuner", "Lufthavnsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "2", 0⟩, ⟨"§ 3, stk. 4", "5", 0⟩, ⟨"§ 4, stk. 5", "22", 2⟩, ⟨"§ 6, stk. 2", "3", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "4", 5⟩, ⟨"§ 8, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 5", "§ 22", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240143505
