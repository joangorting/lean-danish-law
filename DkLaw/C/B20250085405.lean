import DkLaw.Basic
import DkLaw.D.A20150123729
import DkLaw.D.A20260038729
import DkLaw.D.A20260042029
import DkLaw.D.A20260087029
import DkLaw.D.A20260098329
import DkLaw.D.B20140069305

namespace DkLaw.C.B20250085405
open DkLaw

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20150123729", "37", 0⟩, ⟨"§ 16, stk. 2", "A20150123729", "38", 0⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260038729", "10 b", 0⟩, ⟨"§ 5, stk. 1", "A20260038729", "10 c", 0⟩, ⟨"§ 5, stk. 1", "A20260038729", "10 d", 0⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260042029", "20", 0⟩, ⟨"§ 4, stk. 3", "A20260042029", "22", 0⟩, ⟨"§ 13", "A20260042029", "20", 0⟩, ⟨"§ 13", "A20260042029", "22", 0⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260087029", "7", 1⟩, ⟨"§ 5, stk. 1", "A20260087029", "7 a", 1⟩, ⟨"§ 5, stk. 1", "A20260087029", "7 a", 2⟩, ⟨"§ 5, stk. 1", "A20260087029", "9", 1⟩, ⟨"§ 5, stk. 1", "A20260087029", "9", 3⟩, ⟨"§ 5, stk. 1", "A20260087029", "9", 4⟩, ⟨"§ 5, stk. 1", "A20260087029", "19 c", 4⟩, ⟨"§ 5, stk. 1", "A20260087029", "19 d", 6⟩, ⟨"§ 5, stk. 1", "A20260087029", "19 e", 2⟩, ⟨"§ 5, stk. 1", "A20260087029", "33", 5⟩, ⟨"§ 5, stk. 1", "A20260087029", "9 a", 4⟩, ⟨"§ 5, stk. 2", "A20260087029", "20", 5⟩, ⟨"Indledning (hjemmel)", "A20260087029", "9 a", 7⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_A20260098329_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20260098329", "7", 2⟩]
def expectedExtFaults_A20260098329_0 : List ParaFault := []
theorem ext_verified_A20260098329_0 : checkExtParaRefsTo DkLaw.D.A20260098329.law extRefs_A20260098329_0 = expectedExtFaults_A20260098329_0 := by decide +kernel

def extRefs_B20140069305_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20140069305", "11", 2⟩]
def expectedExtFaults_B20140069305_0 : List ParaFault := []
theorem ext_verified_B20140069305_0 : checkExtParaRefsTo DkLaw.D.B20140069305.law extRefs_B20140069305_0 = expectedExtFaults_B20140069305_0 := by decide +kernel

end DkLaw.C.B20250085405
