import DkLaw.Basic

namespace DkLaw.D.B20150108305
open DkLaw

def law : Law :=
  ⟨"B20150108305", "/eli/lta/2015/1083", "BEKH",
   "Bekendtgørelse om dokumentation af elafgiftsforhold og om registrerede virksomheders overførsel af oplysninger om elafgiftsforhold til Energinet.dk", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 8, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "7", 3⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "15", 2⟩, ⟨"§ 11, stk. 3", "5", 2⟩, ⟨"§ 11, stk. 3", "6", 2⟩, ⟨"§ 11, stk. 3", "8", 2⟩, ⟨"§ 11, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 3", "5", 3⟩, ⟨"§ 11, stk. 3", "6", 3⟩, ⟨"§ 11, stk. 3", "8", 3⟩, ⟨"§ 11, stk. 3", "10", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 1", "7", 3⟩, ⟨"§ 13, stk. 2", "7", 3⟩, ⟨"§ 16, stk. 1", "15", 1⟩, ⟨"§ 17, stk. 2", "4", 0⟩, ⟨"§ 17, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 2", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 7, stk. 3", "stk_out_of_range"⟩, ⟨"§ 13, stk. 1", "§ 7, stk. 3", "stk_out_of_range"⟩, ⟨"§ 13, stk. 2", "§ 7, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150108305
