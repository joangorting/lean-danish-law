import DkLaw.Basic
import DkLaw.D.A20150123829
import DkLaw.D.A20240115029
import DkLaw.D.A20250129829

namespace DkLaw.C.A20160154130
open DkLaw

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 15, stk. 7", "A20150123829", "15", 0⟩, ⟨"§ 15, stk. 7", "A20150123829", "18", 0⟩, ⟨"§ 15, stk. 7", "A20150123829", "19", 2⟩, ⟨"§ 15, stk. 7", "A20150123829", "19", 3⟩, ⟨"§ 15, stk. 7", "A20150123829", "19", 4⟩, ⟨"§ 15, stk. 7", "A20150123829", "19", 5⟩, ⟨"§ 15, stk. 7", "A20150123829", "19", 6⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240115029", "6", 0⟩, ⟨"§ 1, stk. 2", "A20240115029", "11", 0⟩, ⟨"§ 2", "A20240115029", "6", 0⟩, ⟨"§ 2", "A20240115029", "11", 0⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250129829", "298", 0⟩, ⟨"§ 4, stk. 1", "A20250129829", "300", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20160154130
