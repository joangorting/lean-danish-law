import DkLaw.Basic
import DkLaw.D.A20220070030
import DkLaw.D.A20240001229
import DkLaw.D.A20250020729
import DkLaw.D.A20250105929
import DkLaw.D.A20250150029
import DkLaw.D.A20260098429
import DkLaw.D.B20180130205

namespace DkLaw.C.B20180129605
open DkLaw

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 1", "A20220070030", "1", 0⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1", "A20240001229", "2", 0⟩, ⟨"§ 4", "A20240001229", "6", 1⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250020729", "15", 0⟩, ⟨"§ 25", "A20250020729", "1", 0⟩, ⟨"§ 25", "A20250020729", "4", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 24", "A20250105929", "1", 0⟩, ⟨"§ 24", "A20250105929", "2", 0⟩, ⟨"§ 24", "A20250105929", "4", 0⟩, ⟨"§ 24", "A20250105929", "5", 0⟩, ⟨"§ 24", "A20250105929", "46", 0⟩, ⟨"§ 25", "A20250105929", "25", 0⟩, ⟨"§ 26", "A20250105929", "12", 0⟩, ⟨"§ 26", "A20250105929", "14", 0⟩, ⟨"§ 27", "A20250105929", "31", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250150029", "29", 0⟩, ⟨"§ 18, stk. 1", "A20250150029", "29", 0⟩, ⟨"§ 27", "A20250150029", "13", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 2, stk. 1", "A20260098429", "31 a", 0⟩, ⟨"§ 5, stk. 1", "A20260098429", "1", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

def extRefs_B20180130205_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20180130205", "2", 0⟩]
def expectedExtFaults_B20180130205_0 : List ParaFault := []
theorem ext_verified_B20180130205_0 : checkExtParaRefsTo DkLaw.D.B20180130205.law extRefs_B20180130205_0 = expectedExtFaults_B20180130205_0 := by decide +kernel

end DkLaw.C.B20180129605
