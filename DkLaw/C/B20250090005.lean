import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240101429
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260095329
import DkLaw.D.A20260098229

namespace DkLaw.C.B20250090005
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 60", "A20140043329", "27", 6⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 32, stk. 4", "A20240101429", "14", 0⟩, ⟨"§ 32, stk. 4", "A20240101429", "15", 0⟩, ⟨"§ 32, stk. 4", "A20240101429", "16", 0⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 12, stk. 2", "A20250129429", "69", 0⟩, ⟨"§ 42, stk. 3", "A20250129429", "180", 0⟩, ⟨"§ 59", "A20250129429", "152", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3", "A20250129829", "770", 1⟩, ⟨"§ 4", "A20250129829", "770 a", 0⟩, ⟨"§ 5", "A20250129829", "771", 0⟩, ⟨"§ 5", "A20250129829", "773", 0⟩, ⟨"§ 6", "A20250129829", "774", 0⟩, ⟨"§ 8, stk. 1", "A20250129829", "770", 2⟩, ⟨"§ 9, stk. 1", "A20250129829", "770", 2⟩, ⟨"§ 12, stk. 1", "A20250129829", "770", 2⟩, ⟨"§ 12, stk. 1", "A20250129829", "777", 0⟩, ⟨"§ 12, stk. 2", "A20250129829", "777", 1⟩, ⟨"§ 12, stk. 2", "A20250129829", "771", 5⟩, ⟨"§ 12, stk. 3", "A20250129829", "777", 1⟩, ⟨"§ 12, stk. 4", "A20250129829", "777", 0⟩, ⟨"§ 14", "A20250129829", "777", 1⟩, ⟨"§ 16", "A20250129829", "808", 0⟩, ⟨"§ 29, stk. 3", "A20250129829", "775", 5⟩, ⟨"§ 33, stk. 1", "A20250129829", "771", 5⟩, ⟨"§ 40, stk. 1", "A20250129829", "771", 1⟩, ⟨"§ 42, stk. 1", "A20250129829", "771", 1⟩, ⟨"§ 42, stk. 2", "A20250129829", "771", 2⟩, ⟨"§ 42, stk. 3", "A20250129829", "771", 3⟩, ⟨"§ 44, stk. 1", "A20250129829", "771", 1⟩, ⟨"§ 44, stk. 2", "A20250129829", "771", 4⟩, ⟨"§ 57", "A20250129829", "771", 1⟩, ⟨"§ 57", "A20250129829", "771", 2⟩, ⟨"§ 57", "A20250129829", "771", 3⟩, ⟨"§ 57", "A20250129829", "771", 4⟩, ⟨"§ 62", "A20250129829", "772", 1⟩, ⟨"§ 63, stk. 4", "A20250129829", "772", 1⟩, ⟨"§ 66, stk. 1", "A20250129829", "772", 2⟩, ⟨"§ 66, stk. 4", "A20250129829", "772", 1⟩, ⟨"§ 73, stk. 2", "A20250129829", "772", 2⟩, ⟨"§ 85", "A20250129829", "776 a", 1⟩, ⟨"§ 88", "A20250129829", "775", 5⟩, ⟨"§ 89", "A20250129829", "775", 5⟩, ⟨"§ 92, stk. 1", "A20250129829", "775", 1⟩, ⟨"§ 92, stk. 2", "A20250129829", "775", 2⟩, ⟨"§ 92, stk. 2", "A20250129829", "775", 3⟩, ⟨"§ 92, stk. 3", "A20250129829", "775", 4⟩, ⟨"§ 97, stk. 1", "A20250129829", "733", 0⟩, ⟨"§ 98, stk. 1", "A20250129829", "778", 0⟩, ⟨"§ 99", "A20250129829", "771", 1⟩, ⟨"§ 99", "A20250129829", "771", 2⟩, ⟨"§ 99", "A20250129829", "771", 3⟩, ⟨"§ 99", "A20250129829", "771", 4⟩, ⟨"§ 100", "A20250129829", "772", 1⟩, ⟨"§ 101", "A20250129829", "770", 0⟩, ⟨"§ 101", "A20250129829", "773", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "772", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "776 a", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 32, stk. 4", "A20260095329", "36", 0⟩, ⟨"§ 32, stk. 4", "A20260095329", "37", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 12, stk. 4", "A20260098229", "31", 2⟩, ⟨"§ 22", "A20260098229", "32", 0⟩, ⟨"§ 29, stk. 3", "A20260098229", "66", 0⟩, ⟨"§ 77, stk. 2", "A20260098229", "58", 0⟩, ⟨"§ 88", "A20260098229", "65", 0⟩, ⟨"§ 88", "A20260098229", "65 a", 0⟩, ⟨"§ 89", "A20260098229", "66", 0⟩, ⟨"§ 91", "A20260098229", "66 b", 1⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20250090005
