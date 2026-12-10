import DkLaw.Basic
import DkLaw.D.A20240102129
import DkLaw.D.A20250150029
import DkLaw.D.A20260068029
import DkLaw.D.B20170082905

namespace DkLaw.C.B20140041605
open DkLaw

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240102129", "10", 1⟩, ⟨"§ 1, stk. 2", "A20240102129", "10", 1⟩, ⟨"§ 1, stk. 2", "A20240102129", "10", 2⟩, ⟨"§ 1, stk. 3", "A20240102129", "10", 3⟩, ⟨"§ 3, stk. 2", "A20240102129", "10", 3⟩, ⟨"§ 4, stk. 1", "A20240102129", "10", 1⟩, ⟨"§ 4, stk. 1", "A20240102129", "7", 2⟩, ⟨"§ 4, stk. 2", "A20240102129", "10", 1⟩, ⟨"§ 4, stk. 2", "A20240102129", "10", 3⟩, ⟨"§ 4, stk. 6", "A20240102129", "10", 1⟩, ⟨"§ 4, stk. 6", "A20240102129", "10", 3⟩, ⟨"§ 4, stk. 8", "A20240102129", "10", 4⟩, ⟨"§ 4, stk. 8", "A20240102129", "10", 1⟩, ⟨"§ 4, stk. 8", "A20240102129", "10", 3⟩, ⟨"§ 7, stk. 1", "A20240102129", "10", 5⟩, ⟨"§ 8, stk. 1", "A20240102129", "10", 6⟩, ⟨"§ 9, stk. 1", "A20240102129", "10", 1⟩, ⟨"§ 9, stk. 2", "A20240102129", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20240102129", "10", 6⟩, ⟨"Indledning (hjemmel)", "A20240102129", "10", 7⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20250150029", "7", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260068029", "11", 0⟩, ⟨"§ 13, stk. 1", "A20260068029", "11 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_B20170082905_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "B20170082905", "1", 0⟩]
def expectedExtFaults_B20170082905_0 : List ParaFault := []
theorem ext_verified_B20170082905_0 : checkExtParaRefsTo DkLaw.D.B20170082905.law extRefs_B20170082905_0 = expectedExtFaults_B20170082905_0 := by decide +kernel

end DkLaw.C.B20140041605
