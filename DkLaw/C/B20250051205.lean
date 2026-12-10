import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260038729
import DkLaw.D.A20260047029
import DkLaw.D.A20260087029
import DkLaw.D.B20260056105

namespace DkLaw.C.B20250051205
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 34", "A20240028029", "30", 7⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260038729", "4", 0⟩, ⟨"§ 3", "A20260038729", "10", 0⟩, ⟨"§ 4, stk. 1", "A20260038729", "5", 0⟩, ⟨"§ 5", "A20260038729", "3", 0⟩, ⟨"§ 6", "A20260038729", "13", 0⟩, ⟨"§ 6", "A20260038729", "13 a", 0⟩, ⟨"§ 7, stk. 1", "A20260038729", "6", 0⟩, ⟨"§ 14", "A20260038729", "10 c", 0⟩, ⟨"§ 15, stk. 3", "A20260038729", "10 d", 3⟩, ⟨"§ 21, stk. 1", "A20260038729", "1 a", 0⟩, ⟨"§ 24, stk. 1", "A20260038729", "2 k", 0⟩, ⟨"§ 25", "A20260038729", "2 k", 3⟩, ⟨"§ 26", "A20260038729", "2 k", 3⟩, ⟨"§ 27, stk. 1", "A20260038729", "2 a", 0⟩, ⟨"§ 32", "A20260038729", "2 l", 0⟩, ⟨"§ 39, stk. 4", "A20260038729", "15 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260038729", "1 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260038729", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20260038729", "2 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260038729", "2 c", 7⟩, ⟨"Indledning (hjemmel)", "A20260038729", "2 d", 3⟩, ⟨"Indledning (hjemmel)", "A20260038729", "2 h", 0⟩, ⟨"Indledning (hjemmel)", "A20260038729", "2 k", 8⟩, ⟨"Indledning (hjemmel)", "A20260038729", "3", 6⟩, ⟨"Indledning (hjemmel)", "A20260038729", "5", 5⟩, ⟨"Indledning (hjemmel)", "A20260038729", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20260038729", "10 g", 0⟩, ⟨"Indledning (hjemmel)", "A20260038729", "15 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260038729", "15 d", 4⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20260047029", "23 a", 4⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 6", "A20260087029", "9", 4⟩, ⟨"§ 6", "A20260087029", "33", 3⟩, ⟨"§ 6", "A20260087029", "33", 4⟩, ⟨"§ 6", "A20260087029", "33", 5⟩, ⟨"§ 6", "A20260087029", "33", 6⟩, ⟨"§ 6", "A20260087029", "33", 7⟩, ⟨"§ 6", "A20260087029", "9", 3⟩, ⟨"§ 19, stk. 1", "A20260087029", "13 b", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_B20260056105_0 : List ExtParaRef := [⟨"§ 39, stk. 2", "B20260056105", "48", 0⟩]
def expectedExtFaults_B20260056105_0 : List ParaFault := []
theorem ext_verified_B20260056105_0 : checkExtParaRefsTo DkLaw.D.B20260056105.law extRefs_B20260056105_0 = expectedExtFaults_B20260056105_0 := by decide +kernel

end DkLaw.C.B20250051205
