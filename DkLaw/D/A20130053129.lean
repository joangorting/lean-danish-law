import DkLaw.Basic

namespace DkLaw.D.A20130053129
open DkLaw

def law : Law :=
  ⟨"A20130053129", "/eli/lta/2013/531", "LBKH",
   "Bekendtgørelse af lov om Danmarks Tekniske Universitets (DTU) overgang til selveje", "DTU-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "14" ⟨"repealed", 0, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "5" ⟨"repealed", 0, []⟩ .leaf) "6" ⟨"repealed", 0, []⟩ .leaf) "6 a" ⟨"active", 1, []⟩ (.node .leaf "6 b" ⟨"active", 1, []⟩ .leaf)) "6 c" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 4", "4", 1⟩, ⟨"§ 4", "4", 2⟩, ⟨"§ 6 b", "6 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 4, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130053129
