import DkLaw.Basic
import DkLaw.D.A20250106529
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429
import DkLaw.D.B20230140805
import DkLaw.D.B20240102705

namespace DkLaw.C.B20190153605
open DkLaw

def extRefs_A20250106529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250106529", "16 a", 0⟩, ⟨"§ 1, stk. 2", "A20250106529", "16 b", 0⟩, ⟨"§ 2", "A20250106529", "16 a", 2⟩, ⟨"§ 2", "A20250106529", "16 a", 1⟩, ⟨"§ 2", "A20250106529", "16 b", 0⟩, ⟨"§ 2", "A20250106529", "27", 2⟩, ⟨"§ 3, stk. 1", "A20250106529", "16 a", 2⟩, ⟨"§ 15, stk. 1", "A20250106529", "16 a", 0⟩, ⟨"§ 15, stk. 1", "A20250106529", "16 b", 0⟩, ⟨"§ 15, stk. 4", "A20250106529", "16 a", 2⟩, ⟨"§ 18, stk. 2", "A20250106529", "16 a", 2⟩, ⟨"§ 18, stk. 2", "A20250106529", "41", 0⟩, ⟨"§ 18, stk. 3", "A20250106529", "16 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250106529", "54", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "54", 3⟩, ⟨"Indledning (hjemmel)", "A20250106529", "63", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "66", 0⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69", 1⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69", 2⟩, ⟨"Indledning (hjemmel)", "A20250106529", "69 a", 0⟩]
def expectedExtFaults_A20250106529_0 : List ParaFault := []
theorem ext_verified_A20250106529_0 : checkExtParaRefsTo DkLaw.D.A20250106529.law extRefs_A20250106529_0 = expectedExtFaults_A20250106529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 2", "A20260084229", "33", 0⟩, ⟨"§ 18, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 18, stk. 2", "A20260084229", "41 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "83", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260096429", "64 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260096429", "64 b", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

def extRefs_B20230140805_0 : List ExtParaRef := [⟨"§ 2", "B20230140805", "1", 2⟩, ⟨"§ 4, stk. 4", "B20230140805", "1", 2⟩, ⟨"§ 5, stk. 5", "B20230140805", "1", 2⟩, ⟨"§ 10, stk. 4", "B20230140805", "1", 2⟩, ⟨"§ 14, stk. 1", "B20230140805", "49", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "54", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "55", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "56", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "58", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "59", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "60", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "61", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "62", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "73", 5⟩, ⟨"§ 14, stk. 1", "B20230140805", "74", 5⟩, ⟨"§ 14, stk. 1", "B20230140805", "75", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "79", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "81", 1⟩, ⟨"§ 14, stk. 1", "B20230140805", "82", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "83", 1⟩, ⟨"§ 14, stk. 1", "B20230140805", "84", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "86", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "88", 0⟩, ⟨"§ 14, stk. 1", "B20230140805", "90", 2⟩, ⟨"§ 17, stk. 2", "B20230140805", "49", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "54", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "55", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "56", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "58", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "59", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "60", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "61", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "62", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "73", 5⟩, ⟨"§ 17, stk. 2", "B20230140805", "74", 5⟩, ⟨"§ 17, stk. 2", "B20230140805", "75", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "79", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "81", 1⟩, ⟨"§ 17, stk. 2", "B20230140805", "82", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "83", 1⟩, ⟨"§ 17, stk. 2", "B20230140805", "84", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "86", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "88", 0⟩, ⟨"§ 17, stk. 2", "B20230140805", "90", 2⟩]
def expectedExtFaults_B20230140805_0 : List ParaFault := []
theorem ext_verified_B20230140805_0 : checkExtParaRefsTo DkLaw.D.B20230140805.law extRefs_B20230140805_0 = expectedExtFaults_B20230140805_0 := by decide +kernel

def extRefs_B20240102705_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "B20240102705", "51", 0⟩]
def expectedExtFaults_B20240102705_0 : List ParaFault := []
theorem ext_verified_B20240102705_0 : checkExtParaRefsTo DkLaw.D.B20240102705.law extRefs_B20240102705_0 = expectedExtFaults_B20240102705_0 := by decide +kernel

end DkLaw.C.B20190153605
